From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Mon, 04 Nov 2024 09:33:36 +0000
Message-ID: <353078.c2454211036@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2454211036
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I add another `apple-sdk_*` to the build inputs, the highest SDK is selected.

Sounds like an unnecessary risk, why not simply `.override` it ?
