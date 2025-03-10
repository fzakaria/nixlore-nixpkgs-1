From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Mon, 10 Mar 2025 19:51:31 +0000
Message-ID: <387590.c2711667887@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2711667887
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. I'm not at my desktop right now so I can't troubleshoot it. Could you send the contents of the openvrpaths.path file, before and after overriding? I think the issue is because WiVRn is linking against some version of OpenComposite and overriding it in the package doesn't appear to change that. That would be fine and all but that doesn't explain why OpenComposite itself doesn't appear to work. It's possible the Nixpkgs version doesn't but that seems unlikely considering it was recently updated to the tagged versions.
