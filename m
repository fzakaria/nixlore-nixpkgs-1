From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: (with enabled incus ui) Uploading an ISO in the web UI hangs on "Validating ISO"
Date: Sat, 09 Mar 2024 13:19:13 +0000
Message-ID: <294376.c1986855439@nixpkgs.nixlore.dev>
In-Reply-To: <294376@nixpkgs.nixlore.dev>
References: <294376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294376#issuecomment-1986855439
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be willing to open a pull request to fix the incus UI? I like that your package is all encompassing, as the LXD dependency may go away in the future.

Pull request is here:
https://github.com/NixOS/nixpkgs/pull/294497

This fixes what was unimplemented in the current implementation of the patches in a simple way with sed commands. I figure that initially, a simple fix like this is best.

I can confirm that it fixes the ISO issue, and the branding issue, described in this bug report.
