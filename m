From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Sat, 01 Mar 2025 22:41:21 +0000
Message-ID: <376490.c2692453103@nixpkgs.nixlore.dev>
In-Reply-To: <376490@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#issuecomment-2692453103
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabled some of the assertions when using an extra JSON file seeing how we don't have access to the entire Kanidm state and checking for e.g. unknown entities or groups is impossible
