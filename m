From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] home-assistant: 2024.5.5 -> 2024.6.0
Date: Thu, 06 Jun 2024 23:45:29 +0000
Message-ID: <317573.c2153579296@nixpkgs.nixlore.dev>
In-Reply-To: <317573@nixpkgs.nixlore.dev>
References: <317573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317573#issuecomment-2153579296
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed lots of mime-types are off, since for example mailcap uses `audio/x-flac` instead of `audio/flac`, and we lack `audio/mp3`. Need to investigate where they source their mimetypes and potentially check the impact of substituting them.
