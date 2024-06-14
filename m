From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nvidia-ctk with nvidia-container-toolkit
Date: Fri, 14 Jun 2024 07:29:26 +0000
Message-ID: <317199.c2167408802@nixpkgs.nixlore.dev>
In-Reply-To: <317199@nixpkgs.nixlore.dev>
References: <317199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317199#issuecomment-2167408802
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @rutrum,

Thank you for your contribution. What is the main use case of having the nvidia-ctk mounted within the container? As far as I am aware, it's useful on the host side to configure CDI to properly set up the containerized environment. I weighted adding it inside the container, but I failed to see a reason to do so.

The patch you provided effectively makes the `nvidia-ctk` available within the container with the change I proposed to your diff. What I wonder is what is the use case for doing so.

Thanks!
