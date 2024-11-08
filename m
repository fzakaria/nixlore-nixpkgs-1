From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/keepassxc: fix test
Date: Fri, 08 Nov 2024 19:25:38 +0000
Message-ID: <353938.c2465591596@nixpkgs.nixlore.dev>
In-Reply-To: <353938@nixpkgs.nixlore.dev>
References: <353938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353938#issuecomment-2465591596
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux seems to struggle both on ofborg and on my machines. It fails to detect the password prompt

Here is the one for x86_64-linux:

![image](https://github.com/user-attachments/assets/b2c3bd8a-e4cd-49ff-ba7e-234f38d32c41)


And here is the one for aarch64-linux:

![image](https://github.com/user-attachments/assets/0aa1a1ac-28c9-404c-9fa1-055318202293)
