From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AmneziaVPN-client
Date: Mon, 23 Dec 2024 18:48:28 +0000
Message-ID: <338380.c2560157601@nixpkgs.nixlore.dev>
In-Reply-To: <338380@nixpkgs.nixlore.dev>
References: <338380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338380#issuecomment-2560157601
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a couple of evenings alone, I managed to make it work.
![Screenshot_20241223_213659](https://github.com/user-attachments/assets/6d59e1ac-5727-4aa6-a951-7c38fdc223ba)

It was easy to launch the GUI part of Amnezia, but the backend service is more difficult. I had to make a few patches to make it work, but that's what it is.

I need more time to make a good PR with nixos module like `programs.amneziaVPN.enable = true;`.
And we need to test a full functionality of Amnezia, because this app is complex and can do a lot of things.
