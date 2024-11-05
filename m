From: "joaocandre" <joaocandre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing GNOME extension's settings logs me out
Date: Tue, 05 Nov 2024 19:48:53 +0000
Message-ID: <352917.c2458027659@nixpkgs.nixlore.dev>
In-Reply-To: <352917@nixpkgs.nixlore.dev>
References: <352917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352917#issuecomment-2458027659
X-GitHub-Login: joaocandre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@4r7if3x that is rather weird, unsure what could be causing, it never happened to me (I've only tested in Arch, but that shouldn't make a difference)

The particular implementation is in [here](https://github.com/joaocandre/sticky-notes-integration/blob/c9f6c324b0defd33ee0065229d6753f8f0daeb9f/shell/stickyNotesIndicator.js#L182) and was mostly inspired by [Arch Linux Updates Indicator](https://github.com/RaphaelRochet/arch-update/blob/81aeb42635ea40362470d34ace6523f9a53afee8/extension.js#L204); you could try to install that extension and check if moving the indicator also logs you out.
