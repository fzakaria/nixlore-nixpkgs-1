From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Fri, 14 Feb 2025 13:44:45 +0000
Message-ID: <376100.c2659377465@nixpkgs.nixlore.dev>
In-Reply-To: <376100@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#issuecomment-2659377465
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're not planning on backporting this to 24.11 right? Without removing version 4.0 it would be possible but I don't think it's a good idea, due to the incompatibility of the plugins.
