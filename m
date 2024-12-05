From: "threddast" <threddast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: assign an optional priority variable to externalPlugins
Date: Thu, 05 Dec 2024 15:55:25 +0000
Message-ID: <361821.c2520700682@nixpkgs.nixlore.dev>
In-Reply-To: <361821@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821#issuecomment-2520700682
X-GitHub-Login: threddast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it so that if no priority is specified then the plugin is appended at the end
