From: "Kansattica" <Kansattica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Thu, 19 Dec 2024 23:19:59 +0000
Message-ID: <351093.c2555941822@nixpkgs.nixlore.dev>
In-Reply-To: <351093@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#issuecomment-2555941822
X-GitHub-Login: Kansattica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the solution to correctly setting the permissions for cdrecord and cdrao? Previously, the wrapper set those. When I just add kdePackages.k3b to my systemPackages today, it complains about the permissions.
