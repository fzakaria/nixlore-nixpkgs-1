From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Fri, 21 Jun 2024 04:10:44 +0000
Message-ID: <320836.c2181965336@nixpkgs.nixlore.dev>
In-Reply-To: <320836@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#issuecomment-2181965336
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it's a super-simple change. Thanks for the feedback; I learned a lot about how defaults (or lack thereof) work in the module system. It's nice that a variable which is used but not defined blows up with a good error.
