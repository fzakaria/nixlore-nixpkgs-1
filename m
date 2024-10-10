From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: bring back enablePrivSep option, nixos/release-notes: remove duplicate note
Date: Thu, 10 Oct 2024 07:34:22 +0000
Message-ID: <347578.c2404291517@nixpkgs.nixlore.dev>
In-Reply-To: <347578@nixpkgs.nixlore.dev>
References: <347578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347578#issuecomment-2404291517
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if you try deleting those lines?
https://github.com/NetworkConfiguration/dhcpcd/blob/58230c23e2e4e1c694968f6a09d8cab46ecf9c7a/src/privsep.c#L137-L140
