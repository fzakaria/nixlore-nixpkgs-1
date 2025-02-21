From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 11:22:03 +0000
Message-ID: <362637.c2674289517@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2674289517
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, aarch64-darwin is working now, the issue was that `uname -m` returns `aarch64` on linux, but `arm64` on darwin.

it builds, but fails when trying to execute it

![Screenshot 2025-02-21 at 12 21 33 PM](https://github.com/user-attachments/assets/6013f242-443d-4650-b2aa-41eb324169fb)
