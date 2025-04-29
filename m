From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 29 Apr 2025 23:46:35 +0000
Message-ID: <401798.r2805292667@nixpkgs.nixlore.dev>
In-Reply-To: <401798@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#pullrequestreview-2805292667
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Second pass.

This time looking more into the design of the options with more focus on the proper defaults, descriptions, and helpful references.

Now wondering how hard it would be to set up a NixOS VM test to make this whole beast testable to some degree. It should at least start up, do its migrations, and some endpoints should be reachable with curl or any other http client. The icky part is probably garage (or minio) for S3, but we do have tests for both that you could steal from.
