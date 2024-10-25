From: "purefan" <purefan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitab registry: always using port 5000, ignoring the service config port
Date: Fri, 25 Oct 2024 20:52:57 +0000
Message-ID: <350428.c2438788098@nixpkgs.nixlore.dev>
In-Reply-To: <350428@nixpkgs.nixlore.dev>
References: <350428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350428#issuecomment-2438788098
X-GitHub-Login: purefan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have you opened the port in `networking.firewall.allowedTCPPorts` ?
