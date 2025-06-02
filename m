From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 04:26:08 +0000
Message-ID: <413095.r2886673367@nixpkgs.nixlore.dev>
In-Reply-To: <413095@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#pullrequestreview-2886673367
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR adds the ELSE package for Pure Data, providing a set of externals and abstractions for signal processing, MIDI, and GUI functionality.  
- Adds a package derivation for pd-else with its source fetched from GitHub.  
- Sets up preConfigure substitutions to use system libraries for FFmpeg and custom build flags.  
- Implements postInstall clean-up and postFixup binary patching using patchelf.
