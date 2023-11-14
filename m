From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshx: init at unstable-2023-11-04
Date: Tue, 14 Nov 2023 15:09:13 +0000
Message-ID: <265822.c1810419100@nixpkgs.nixlore.dev>
In-Reply-To: <265822@nixpkgs.nixlore.dev>
References: <265822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265822#issuecomment-1810419100
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But i think to actually run the server building the frontend would also be required, but i think we can postpone that [until self hosting the server is actually supported](https://github.com/ekzhang/sshx/pull/45#issuecomment-1806824666).

Outputs are separate now. Kind of a bummer though, that the server is not self-hostable yet, I didn't know that and was planning on building a nixos-module for it aswell in a second PR.
