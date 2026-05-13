From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Wed, 13 May 2026 13:48:05 +0000
Message-ID: <370444.c4441652893@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-4441652893
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Lassulus, I've been working on a similar effort (RFC 0201: security.artifacts) which focuses specifically on the secret provisioning lifecycle (permissions, systemd ordering, backend-agnostic path injection).

I think our efforts are very complementary: \
ixos-artifacts\ could serve as the low-level provisioner that \ars\ targets for secret 'facts'. I'm looking forward to the meeting today at 16:30 CEST to discuss how we can align these!
