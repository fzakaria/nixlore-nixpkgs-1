From: "EmanuelM153" <EmanuelM153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-adventure: init at 1.20
Date: Sun, 05 Jan 2025 02:33:54 +0000
Message-ID: <370955.c2571476707@nixpkgs.nixlore.dev>
In-Reply-To: <370955@nixpkgs.nixlore.dev>
References: <370955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370955#issuecomment-2571476707
X-GitHub-Login: EmanuelM153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron Thank you for your corrections! I've followed your suggestions and added the upstream tests.
Please let me know if there are any other things to improve 😉.

Btw, I am not quite sure if the commands I added under the `preCheck` attribute are the best solution.
Maybe the problem with cppcheck is solved using an older version, and I don't know if using the `substituteInPlace` command, to replace /bin/echo, is the best approach.
