From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice.nix: improve performance with early cut-off
Date: Wed, 23 Oct 2024 03:49:12 +0000
Message-ID: <350295.c2430805182@nixpkgs.nixlore.dev>
In-Reply-To: <350295@nixpkgs.nixlore.dev>
References: <350295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350295#issuecomment-2430805182
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs with only __splicedPackages changed
Run 1
![Screenshot_20241023_064806_Chrome](https://github.com/user-attachments/assets/852fcd8e-b3cf-40ce-9e87-86efaea09435)

Run 2
![image](https://github.com/user-attachments/assets/00ff8ae0-2261-4576-a526-7b8edc8caa8a)
