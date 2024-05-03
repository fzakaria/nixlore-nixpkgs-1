From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Fri, 03 May 2024 18:51:02 +0000
Message-ID: <286140.c2093585698@nixpkgs.nixlore.dev>
In-Reply-To: <286140@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#issuecomment-2093585698
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seemed to try a smilar thing: #268995
Is there any a big difference that I can't see at first glance?

The PR got closed because the machine id is considered state and should be kept confidential.
Did something change since the old PR got closed?
