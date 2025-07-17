From: "JackKelly-Bellroy" <JackKelly-Bellroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rdkafka: no longer supports SASL/SCRAM authentication
Date: Thu, 17 Jul 2025 08:56:19 +0000
Message-ID: <425304.c3083231249@nixpkgs.nixlore.dev>
In-Reply-To: <425304@nixpkgs.nixlore.dev>
References: <425304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425304#issuecomment-3083231249
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, a fix like https://github.com/confluentinc/librdkafka/pull/5146 applied as a patch may do the trick.
