From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] home-assistant: 2024.10.3 -> 2024.10.4
Date: Sat, 26 Oct 2024 02:29:13 +0000
Message-ID: <351307.c2439185809@nixpkgs.nixlore.dev>
In-Reply-To: <351307@nixpkgs.nixlore.dev>
References: <351307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351307#issuecomment-2439185809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the failures are due to the protobuf update fallout still.

The dremel_3d_printer component will be fixed through the yarl update in the upcoming staging-next merge.
