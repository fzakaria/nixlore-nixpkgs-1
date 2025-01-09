From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: don't specify spirv2dxil output if it's not built
Date: Thu, 09 Jan 2025 05:55:17 +0000
Message-ID: <371771.c2579236103@nixpkgs.nixlore.dev>
In-Reply-To: <371771@nixpkgs.nixlore.dev>
References: <371771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371771#issuecomment-2579236103
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to be conditional, but was removed in #319047. It looks like the output may also be produced if microsoft-experimental" is in vulkanDrivers.
