From: "kellcomnet2" <kellcomnet2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.localtuya: init at 2024.12.1
Date: Wed, 01 Jan 2025 19:34:30 +0000
Message-ID: <369945.c2567121713@nixpkgs.nixlore.dev>
In-Reply-To: <369945@nixpkgs.nixlore.dev>
References: <369945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369945#issuecomment-2567121713
X-GitHub-Login: kellcomnet2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll test later today if i the services migrates without issues. I'm in favor of using a more maintained package.

For what its worth, i removed the rospogrigio instance from HA (ignoring the fact it was in use), added the xZetsubou as a custom repo and installed the xZetsubou instance. restarted HA and all my lights are still working without reprovisioning anything.
