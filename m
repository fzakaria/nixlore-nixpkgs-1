From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK apps are rendered incorrectly (using vulkan?)
Date: Mon, 16 Dec 2024 13:12:36 +0000
Message-ID: <361216.c2545599951@nixpkgs.nixlore.dev>
In-Reply-To: <361216@nixpkgs.nixlore.dev>
References: <361216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361216#issuecomment-2545599951
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Update
I updated my entire system (still on stable nixos-24.11). Now lact (and other GTK apps) launch, but are rendered incorrectly:

Launching the application directly (`lact gui`):
![Bildschirmfoto_20241216_140839](https://github.com/user-attachments/assets/1ff1a734-ed2e-4f4a-b08e-a43a5eb1cd24)

Launching the application with
`GSK_RENDERER=opengl lact gui`
![Bildschirmfoto_20241216_140856](https://github.com/user-attachments/assets/08ae2752-0e49-49d5-a995-a4c035c982e6)

This does also happen with gnomes disk utility tool:
![Bildschirmfoto_20241216_141143](https://github.com/user-attachments/assets/a3106b4f-527e-4432-99c3-401f134beaaa)
![Bildschirmfoto_20241216_141209](https://github.com/user-attachments/assets/b08f86a3-cb0a-4036-9a87-a40feec267e9)
