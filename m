From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Fri, 05 Dec 2025 16:59:02 +0000
Message-ID: <364094.c3617724879@nixpkgs.nixlore.dev>
In-Reply-To: <364094@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#issuecomment-3617724879
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed merge conflicts. I also changed `--set` in our `makeWrapper` to `--set-default`, so people can override these variables if they need to.
