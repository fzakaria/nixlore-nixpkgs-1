From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.resumeDevice: document this needs to be specified for systemd stage1
Date: Sun, 14 Jan 2024 01:06:55 +0000
Message-ID: <278122.c1890812336@nixpkgs.nixlore.dev>
In-Reply-To: <278122@nixpkgs.nixlore.dev>
References: <278122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278122#issuecomment-1890812336
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems systemd 255+ is going to remove this requirement, as it will store the resume device in an EFI variable
