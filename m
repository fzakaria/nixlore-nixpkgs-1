From: "justinlime" <justinlime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsix: Fix Font Issues
Date: Thu, 25 Jan 2024 00:52:27 +0000
Message-ID: <281392.c1909167117@nixpkgs.nixlore.dev>
In-Reply-To: <281392@nixpkgs.nixlore.dev>
References: <281392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281392#issuecomment-1909167117
X-GitHub-Login: justinlime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a way to reproduce the original issue? I don't encounter any error/crash when I run `lsix` (without this change) in some random dir.

It could possibly be dependent on the terminal emulator. It requires a Sixel supported terminal to use. I am using the Foot terminal on Wayland with Sixel enabled. When used in a directory with valid images, it should output the results of all images in the directory with a preview along with the files' name below it.

Heres the output I get when using the current version:
![2024-01-24_18-01-1706144095](https://github.com/NixOS/nixpkgs/assets/119710965/9cfd9c82-4688-43ca-9e43-80ae307ba3f2)


When using the updated version from this PR, here are the results:
![2024-01-24_18-01-1706144054](https://github.com/NixOS/nixpkgs/assets/119710965/45a2ae8c-d50e-48b3-a586-4fa1a59c99b2)


If you aren't able to reproduce on your side, I will attempt to reproduce in a Virtual Machine.
