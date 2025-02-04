From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/soteria: does not work as polkit auth agent
Date: Tue, 04 Feb 2025 06:56:11 +0000
Message-ID: <379104.c2633036405@nixpkgs.nixlore.dev>
In-Reply-To: <379104@nixpkgs.nixlore.dev>
References: <379104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379104#issuecomment-2633036405
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work for me.

Steps to reproduce:

- Run `nix shell nixpkgs/master#soteria`
- Run `soteria`, make sure to disable/force stop any other polkit agent before.
- Run `pkexec --disable-internal-agent`

![Image](https://github.com/user-attachments/assets/66c9d191-d7b3-4838-8949-111c62af33e8)

Couldn't get any other logs.
