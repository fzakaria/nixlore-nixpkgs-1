From: "mgurlitz" <mgurlitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Mon, 12 May 2025 05:13:37 +0000
Message-ID: <406125.c2870862499@nixpkgs.nixlore.dev>
In-Reply-To: <406125@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#issuecomment-2870862499
X-GitHub-Login: mgurlitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for updating this!

I agree this isn't a free license (it includes statements that seem untrue and contradictory) -- and similarly I suspect the proper course of action for Open Web UI would've been to retain a copy of the MIT license that applied to the changes before 0.5.5. 

I don't think it's necessary to retain the MIT label in nixpkgs, but you might consider adding a `longDescription` along the lines of "Code in Open Web UI prior to 0.5.5 was MIT licensed, and since 0.6.6 the project has adopted a modified BSD-3 license with branding requirements."

I think it might also be good to include a mention of the new license in the 25.05 release notes, so users will be notified of the change. Personally I applied an overlay to stay on 0.6.5 on my system until I can switch to a truly "open" alternative.
