From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Fri, 20 Dec 2024 06:59:48 +0000
Message-ID: <351093.c2556404978@nixpkgs.nixlore.dev>
In-Reply-To: <351093@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#issuecomment-2556404978
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the solution to correctly setting the permissions for cdrecord and cdrao? Previously, the wrapper set those. When I just add kdePackages.k3b to my systemPackages today, it complains about the permissions.

K900 said above that

> k3b elevates via kauth [here](https://invent.kde.org/multimedia/k3b/-/blob/master/src/helper/k3bhelper.cpp?ref_type=heads).

So far I only tested CD reading, which might require less permissions than writing CDs.
