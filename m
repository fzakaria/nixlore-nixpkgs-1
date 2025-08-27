From: "piwicode" <piwicode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Wed, 27 Aug 2025 12:52:06 +0000
Message-ID: <410857.c3228090713@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-3228090713
X-GitHub-Login: piwicode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look.

Here is complete [configuration.nix](https://github.com/user-attachments/files/22006713/configuration.nix.txt), [journalctl.log](https://github.com/user-attachments/files/22006715/journalctl.log), [user-service.txt](https://github.com/user-attachments/files/22006930/user-service.txt)

It starts linuxserver vscode-image as a system service and a user service.

The system service works well, and the user service fails with `podman-code-server-user.service: Failed with result 'protocol'`

There are `conmon` errors that might be relevant.
