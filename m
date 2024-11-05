From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:46:09 +0000
Message-ID: <353880.c2458120885@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458120885
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I value discoverability over ease of use. This ideal solution is just as subjectively ideal as the current implementation.

Fair enough! My main fear is that including "UX exceptions" such as SEGGER software in Nixpkgs could cause users to get the wrong idea of how Nixpkgs should be used. New users would be more inclined to enable broken or vulnerable software system-wide if they saw that there is actively maintained software gated behind the warnings, thus rendering them useless.
