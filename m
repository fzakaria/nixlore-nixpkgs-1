From: "JoeDupuis" <JoeDupuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rexml missing strscan
Date: Fri, 14 Jun 2024 05:29:02 +0000
Message-ID: <319714.c2167238985@nixpkgs.nixlore.dev>
In-Reply-To: <319714@nixpkgs.nixlore.dev>
References: <319714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319714#issuecomment-2167238985
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that the upgrade to 3.3.0 fixes github-pages, but I wanted to make sure it doesn't break any other gems.

It looks like kramdown-rfc2629 is the only one causing issues. kramdown-rfc2629 was fixed by pinning the old version of rexml as a temporary solution for the issue. I'll pin the old version of kramdown-rfc2629 (the only difference is the rexml pin) and submit a PR upstream to remove the pin (now that rexml has been fixed).
