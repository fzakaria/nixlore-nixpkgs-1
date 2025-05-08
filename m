From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] home-assistant: 2025.4.4 -> 2025.5.0
Date: Thu, 08 May 2025 06:51:43 +0000
Message-ID: <404653.c2861975303@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653#issuecomment-2861975303
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point integration wants to import tempora, but doesn't depend on it.

Introduced in https://github.com/home-assistant/core/pull/126775, filed an issue.
