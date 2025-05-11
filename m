From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: add sscg to dependencies
Date: Sun, 11 May 2025 22:45:21 +0000
Message-ID: <406288.r2831527214@nixpkgs.nixlore.dev>
In-Reply-To: <406288@nixpkgs.nixlore.dev>
References: <406288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406288#pullrequestreview-2831527214
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR adds the sscg dependency to cockpit to resolve an error when invoking sscg during certificate handling.  
- Adds sscg to the dependency list in the derivation.  
- Includes sscg in the binary path used by the certificate helper.
