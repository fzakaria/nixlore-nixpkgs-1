From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Sat, 01 Jun 2024 06:28:38 +0000
Message-ID: <316239.c2143321548@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#issuecomment-2143321548
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This PR changed the session names, that's why the test is failing.
Since these changes work on both our systems, I'll just fix the test.

Another todo I thought of after submitting is marking the now-removed backend option deprecated, so people having that in their configs get a nice message.
