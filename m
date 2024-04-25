From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mac-robber: init at 1.02
Date: Thu, 25 Apr 2024 06:04:21 +0000
Message-ID: <289532.c2076434665@nixpkgs.nixlore.dev>
In-Reply-To: <289532@nixpkgs.nixlore.dev>
References: <289532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289532#issuecomment-2076434665
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile has a seperate `linux` target that sets `-D_FILE_OFFSET_BITS=64`. Not sure if it affects functionality.
