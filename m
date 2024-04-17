From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] dwarf-fortress: df_permission: Renew permission from Tarn for v50
Date: Wed, 17 Apr 2024 09:31:03 +0000
Message-ID: <304756.patch.55b7756b7d64@nixpkgs.nixlore.dev>
In-Reply-To: <304756@nixpkgs.nixlore.dev>
References: <304756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304756/commits/55b7756b7d64a2ee9b2220475a5a8fd8dd1d8b90
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get permission from Tarn to publish a v50 Dwarf Fortress in nixpkgs.
The last time we did this was in 2010. (moved to df_permission/2010)
---
 pkgs/games/dwarf-fortress/df_permission      | 40 --------------
 pkgs/games/dwarf-fortress/df_permission/2010 | 40 ++++++++++++++
 pkgs/games/dwarf-fortress/df_permission/2024 | 57 ++++++++++++++++++++
 3 files changed, 97 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/games/dwarf-fortress/df_permission
 create mode 100644 pkgs/games/dwarf-fortress/df_permission/2010
 create mode 100644 pkgs/games/dwarf-fortress/df_permission/2024

diff --git a/pkgs/games/dwarf-fortress/df_permission b/pkgs/games/dwarf-fortress/df_permission
deleted file mode 100644
index dc1c0c151e0b..000000000000
--- a/pkgs/games/dwarf-fortress/df_permission
+++ /dev/null
@@ -1,40 +0,0 @@
-From tarn.adams@gmail.com Sat Oct 30 00:56:16 2010
-Date: Fri, 29 Oct 2010 16:56:15 -0800
-From: Tarn Adams <tarn.adams@gmail.com>
-To: roconnor@theorem.ca
-Subject: Re: Dwarf Fortress Redistribution for NixOS
-
-Sure, that redistribution is fine.  I think I've handled the movie
-issue for next time now.  Thanks for the heads up on that.
-
-Tarn
-
-On Fri, Oct 29, 2010 at 6:56 AM,  <roconnor@theorem.ca> wrote:
-> I'd like to distribute a *slightly* modified version of Dwarf Fortress which
-> is needed to run it under the NixOS distribution of Linux (see
-> <https://nixos.org/>
->
-> Modification: The interpreter location /lib/ld-linux.so.2 in
-> lib/Dwarf_Fortress is replaced with the location of ld-linux.so.2 under the
-> NixOS distribution (which is currently
-> /nix/store/l8x3fdy1r6zf441vnqa87lzsvxrjbdz9-glibc-2.11.1/lib/ld-linux.so.2
-> but might change at a later date to something similar).
->
-> I don't need you to recompile Dwarf Fortress.  I can patch the binary itself
-> using patchelf.  I just would like your permission to redistrubute this
-> modified binary.
->
-> Thanks, I'm looking forward to trying out your game and letting other Nix
-> users try it out too.
->
-> P.S. the inital_movies are open in read/write mode instead of read-only mode
-> which causes some issues under NixOS because the inital_movies are stored
-> read-only.  I have a workaround, but you may want to consider opening these
-> files in read-only mode.
->
-> --
-> Russell O'Connor                                      <http://r6.ca/>
-> ``All talk about `theft,''' the general counsel of the American Graphophone
-> Company wrote, ``is the merest claptrap, for there exists no property in
-> ideas musical, literary or artistic, except as defined by statute.''
->
diff --git a/pkgs/games/dwarf-fortress/df_permission/2010 b/pkgs/games/dwarf-fortress/df_permission/2010
new file mode 100644
index 000000000000..dc1c0c151e0b
--- /dev/null
+++ b/pkgs/games/dwarf-fortress/df_permission/2010
@@ -0,0 +1,40 @@
+From tarn.adams@gmail.com Sat Oct 30 00:56:16 2010
+Date: Fri, 29 Oct 2010 16:56:15 -0800
+From: Tarn Adams <tarn.adams@gmail.com>
+To: roconnor@theorem.ca
+Subject: Re: Dwarf Fortress Redistribution for NixOS
+
+Sure, that redistribution is fine.  I think I've handled the movie
+issue for next time now.  Thanks for the heads up on that.
+
+Tarn
+
+On Fri, Oct 29, 2010 at 6:56 AM,  <roconnor@theorem.ca> wrote:
+> I'd like to distribute a *slightly* modified version of Dwarf Fortress which
+> is needed to run it under the NixOS distribution of Linux (see
+> <https://nixos.org/>
+>
+> Modification: The interpreter location /lib/ld-linux.so.2 in
+> lib/Dwarf_Fortress is replaced with the location of ld-linux.so.2 under the
+> NixOS distribution (which is currently
+> /nix/store/l8x3fdy1r6zf441vnqa87lzsvxrjbdz9-glibc-2.11.1/lib/ld-linux.so.2
+> but might change at a later date to something similar).
+>
+> I don't need you to recompile Dwarf Fortress.  I can patch the binary itself
+> using patchelf.  I just would like your permission to redistrubute this
+> modified binary.
+>
+> Thanks, I'm looking forward to trying out your game and letting other Nix
+> users try it out too.
+>
+> P.S. the inital_movies are open in read/write mode instead of read-only mode
+> which causes some issues under NixOS because the inital_movies are stored
+> read-only.  I have a workaround, but you may want to consider opening these
+> files in read-only mode.
+>
+> --
+> Russell O'Connor                                      <http://r6.ca/>
+> ``All talk about `theft,''' the general counsel of the American Graphophone
+> Company wrote, ``is the merest claptrap, for there exists no property in
+> ideas musical, literary or artistic, except as defined by statute.''
+>
diff --git a/pkgs/games/dwarf-fortress/df_permission/2024 b/pkgs/games/dwarf-fortress/df_permission/2024
new file mode 100644
index 000000000000..cdea6958fabd
--- /dev/null
+++ b/pkgs/games/dwarf-fortress/df_permission/2024
@@ -0,0 +1,57 @@
+From: Tarn Adams <tarn.adams@gmail.com>
+Date: Thu, 4 Apr 2024 20:18:35 -0700
+Subject: Re: Dwarf Fortress v50 Redistribution for NixOS
+To: Morgan <me@numin.it>
+
+Yeah, it's fine to continue redistributing the classic version as before.
+
+Ah, yeah, I'm aware of the command line issue.  Hopefully it can be cleaned
+up with some of the other missing functionality like legends mode image
+export.
+
+Tarn
+
+On Wed, Apr 3, 2024 at 1:26 AM Morgan <me@numin.it> wrote:
+
+> Tarn,
+>
+> I maintain the Dwarf Fortress package for NixOS (<https://nixos.org>),
+> and wanted to double check with you that packaging v50.x and later is
+> still okay. One of our maintainers previously received permission, but
+> that was 14(!) years ago:
+>
+>
+> https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/dwarf-fortress/df_permission
+>
+> Users installing Dwarf Fortress using Nix automatically pull the
+> tar.bz2 classic builds from the Bay 12 Games site. The Nix package
+> recipes make minor changes to some of the executable files; namely,
+> patching paths to shared object files like SDL, ld-linux.so, and
+> libc++ using patchelf. Users who install Nix or run NixOS can run this
+> whole process automatically and have a working Dwarf Fortress with:
+>
+> `nix run nixpkgs#dwarf-fortress`
+>
+> We don't and can't distribute any of the files from Steam, though
+> users who buy the game can link the Steam game data directory into
+> their Nix Dwarf Fortress data directory and use the tile packs from
+> the Steam version, if they like.
+>
+> ~
+>
+> Enough of that formality: thanks for the game, it's a blast and a joy
+> for the imagination. I use it to make maps for large scale (50+
+> people) D&D campaigns in Southern California.
+>
+> BTW, automatic world generation mode using the command line seems to
+> be broken in v50.12. It navigates to the worldgen menu but doesn't get
+> farther. I'm hoping I can release some Nix scripts that people can use
+> to export world images and such in batch mode at some point, so I
+> don't have to even mess with extracting the game files to get
+> interesting map exports.
+>
+> Thanks,
+> Morgan Jones
+> ----
+> < We are failing in translating hyperreal concepts >  -The Board
+>
