From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No hardware acceleration in photoprism
Date: Tue, 08 Oct 2024 18:27:33 +0000
Message-ID: <347056.c2400543981@nixpkgs.nixlore.dev>
In-Reply-To: <347056@nixpkgs.nixlore.dev>
References: <347056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347056#issuecomment-2400543981
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A suitable approach might be to add a `services.photoprism.gpuAccess` option with `default = true;`.

Then a user may choose if they want to (not) make the relevant devices available, but gets the “normal” hardware acceleration by default.
