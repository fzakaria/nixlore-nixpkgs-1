From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_14
Date: Fri, 14 Feb 2025 01:51:23 +0000
Message-ID: <381880.c2658081250@nixpkgs.nixlore.dev>
In-Reply-To: <381880@nixpkgs.nixlore.dev>
References: <381880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381880#issuecomment-2658081250
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm there is still this build failure **after** [#380775](https://github.com/NixOS/nixpkgs/pull/380775)

https://github.com/NixOS/nixpkgs/pull/380775 removes the `lib` output and the log in this issue shows that the `lib` output still exists and therefor doesn't contain the fix.
