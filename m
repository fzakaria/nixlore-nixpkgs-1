From: "htkarabulut" <htkarabulut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.145.1 -> 0.146.3
Date: Thu, 01 Aug 2024 03:11:42 +0000
Message-ID: <331354.c2261876625@nixpkgs.nixlore.dev>
In-Reply-To: <331354@nixpkgs.nixlore.dev>
References: <331354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331354#issuecomment-2261876625
X-GitHub-Login: htkarabulut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it builds successfully on me:
```
unitythemaker@blazingfast ~> nix build github:GaetanLepage/nixpkgs/zed#zed-editor
unitythemaker@blazingfast ~> 
```

Also able to launch it:
![image](https://github.com/user-attachments/assets/c528ead6-2545-4207-ab90-2f9cc11ed76a)
```
unitythemaker@blazingfast ~> cd result/
unitythemaker@blazingfast ~/result> ls
bin  libexec  share
unitythemaker@blazingfast ~/result> bin/zed
```
