From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mainsail service: fail to upload large gcode files
Date: Sun, 27 Apr 2025 10:45:10 +0000
Message-ID: <339447.c2833382123@nixpkgs.nixlore.dev>
In-Reply-To: <339447@nixpkgs.nixlore.dev>
References: <339447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339447#issuecomment-2833382123
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fluidd has the exact same problem, with [the same workaround](https://github.com/code-supply/code-supply/blob/c74a4439d13f399a4030dd9bdb3e2343aa9de4be/boxes/common/3d-printing-server.nix#L57). Interestingly, Fluidd would accept the partial upload, then my printer would crash when it got to the end of the truncated file! Perhaps both fluidd and mainsail should set this `extraConfig`.
