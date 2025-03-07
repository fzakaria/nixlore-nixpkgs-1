From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Fri, 07 Mar 2025 07:12:12 +0000
Message-ID: <387590.c2705698172@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2705698172
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.23.2 update added support for the opencomposite search path, meaning that WiVRn now configures its own openvrpaths.path and overrides any user defined one. I dont remember if opencomposite in nixpkgs currently works, but it might not. Were you using a custom or different version of opencomposite?
