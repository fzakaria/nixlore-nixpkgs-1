From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update all Firefox/Thunderbird packages
Date: Tue, 29 Oct 2024 19:21:04 +0000
Message-ID: <352161.c2445136159@nixpkgs.nixlore.dev>
In-Reply-To: <352161@nixpkgs.nixlore.dev>
References: <352161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352161#issuecomment-2445136159
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @SuperSandro2000

As Mozilla has not released a patch for Thunderbird 115, it will be removed in this PR. The package Betterbird you maintain currently relies on it, so I have updated it to not pull in 115 anymore and marked it as broken for now. They seem to be working on updating to Thunderbird 128 currently, so it can probably be unbroken again.
