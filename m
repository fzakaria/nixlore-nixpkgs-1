From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 20:59:47 +0000
Message-ID: <406725.c2877929520@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2877929520
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified the package to build from source instead of extracting the .deb file.
Attribution: I adapted the working configuration found [here](https://github.com/NordSecurity/nordvpn-linux/issues/355#issuecomment-2480381945).

Verified that core features function correctly.
![2025-05-13-232059_hyprshot](https://github.com/user-attachments/assets/00f2cfe2-ecf7-4d47-93d9-9041124fe605)

Thank you all for your time!
