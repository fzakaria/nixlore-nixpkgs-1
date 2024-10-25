From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doctave: fix build
Date: Fri, 25 Oct 2024 23:06:00 +0000
Message-ID: <351161.c2439022764@nixpkgs.nixlore.dev>
In-Reply-To: <351161@nixpkgs.nixlore.dev>
References: <351161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351161#issuecomment-2439022764
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change undoes the effort to avoid vendoring `Cargo.lock`

![image](https://github.com/user-attachments/assets/73bf945d-56f8-4c1b-80d3-25f554edc95a)

Is it neccesary?
