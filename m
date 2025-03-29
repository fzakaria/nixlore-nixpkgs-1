From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] code-cursor: fix updateScript
Date: Sat, 29 Mar 2025 14:44:56 +0000
Message-ID: <392431.c2763399729@nixpkgs.nixlore.dev>
In-Reply-To: <392431@nixpkgs.nixlore.dev>
References: <392431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392431#issuecomment-2763399729
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is the script reports to stdout rather than stderr. I made it also output the stdout on failure and you can see

Is that a general thing with the update script or would I need to change this in every command?
