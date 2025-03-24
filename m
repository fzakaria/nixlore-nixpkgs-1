From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apacheKafka: init at 4.0.0
Date: Mon, 24 Mar 2025 06:06:47 +0000
Message-ID: <392450.c2746988929@nixpkgs.nixlore.dev>
In-Reply-To: <392450@nixpkgs.nixlore.dev>
References: <392450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392450#issuecomment-2746988929
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great, but should we maybe add a release note now that the the default `apacheKafka` version only supports KRaft? I assume people will have to migrate manually before upgrading, and I'm unsure what the failure mode looks like.
