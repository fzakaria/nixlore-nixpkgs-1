From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: add k3s label
Date: Wed, 08 May 2024 01:07:21 +0000
Message-ID: <309867.c2099545574@nixpkgs.nixlore.dev>
In-Reply-To: <309867@nixpkgs.nixlore.dev>
References: <309867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309867#issuecomment-2099545574
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dont.

Makes sense. Thanks for answering.

> What do you think of using "kubernetes" tag ? 

Not a good idea. I think, it is best to keep it separate. As they are separate topics/projects managed by different people for different purposes.

K3s is for IoT/Edge, SBCs like Raspberry Pi, heavily patched, stripped and adapted for low resource usage.
Kubernetes is used in (large) servers, where bloat is fine.
Think of: RabbitMQ and Mosquito (similar in interface but implemented differently). Or Java and JavaScript (similar in name). Or Application programming vs Embedded programming (opposites in size, macro and micro).
Different tools, optimized for different purposes.

Different: source code, packaging, maintainers, patches, process, documentation, tests, modules, bugs, etc. Diverging in many ways, even communities.

> in practice for now it just tags k3s files as you wanted and if kubernetes-related maintainers want to add their soft they can ?

Upkeep wise I don't see a good reason to conflate Kubernetes with K3s.

I'm only seeking to add K3s tag, which is what I maintain.
