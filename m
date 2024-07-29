From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: 2.3.6 -> 3.0.0
Date: Mon, 29 Jul 2024 18:17:43 +0000
Message-ID: <328055.c2256609511@nixpkgs.nixlore.dev>
In-Reply-To: <328055@nixpkgs.nixlore.dev>
References: <328055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328055#issuecomment-2256609511
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They did release 3.0.0 but it is not stable? 😕

From what I could gather, version 3.0 is stable for Beancount, but breaks Fava. Beancount was divided into subprojects, with beanbulp being the tool responsible for importing data abd Fava is not compatible with beangulp yet.
