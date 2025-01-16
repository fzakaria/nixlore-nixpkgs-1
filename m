From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: Log message about missing libudev
Date: Thu, 16 Jan 2025 09:07:35 +0000
Message-ID: <358166.c2594953214@nixpkgs.nixlore.dev>
In-Reply-To: <358166@nixpkgs.nixlore.dev>
References: <358166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358166#issuecomment-2594953214
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging this @FliegendeWurst. I think for people using the Gradle wrapper, they need to duplicate the fix somehow into their local `gradle.properties` so that it's picked up by wrapper installations. Should be possible to do that using the Gradle home manager module.
