From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: unpriv containers fail to start on 25.05 with "Failed to preserve net namespace"
Date: Thu, 05 Jun 2025 13:59:02 +0000
Message-ID: <414057.c2944533860@nixpkgs.nixlore.dev>
In-Reply-To: <414057@nixpkgs.nixlore.dev>
References: <414057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414057#issuecomment-2944533860
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works on unstable, but not on 25.05? How long has this arrangement persisted? I guess it's possible https://github.com/NixOS/nixpkgs/pull/411282 affects this, so I've marked it for backport.

Admittedly I know very little about using bare lxc containers. I maintain the lxc package primarily for use with incus, so I lean on users of bare lxc to help troubleshoot things with their use.
