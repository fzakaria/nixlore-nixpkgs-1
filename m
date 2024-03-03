From: "shahinism" <shahinism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pre-start Script Fails for OCI Containers with Slash in Image Name
Date: Sun, 03 Mar 2024 15:21:19 +0000
Message-ID: <293033.c1975195454@nixpkgs.nixlore.dev>
In-Reply-To: <293033@nixpkgs.nixlore.dev>
References: <293033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293033#issuecomment-1975195454
X-GitHub-Login: shahinism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out the actual error was due to `socket` misconfiguration, and not being available without explicit configuration of docker service.
