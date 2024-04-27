From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Sat, 27 Apr 2024 08:10:27 +0000
Message-ID: <306548.c2080410925@nixpkgs.nixlore.dev>
In-Reply-To: <306548@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#issuecomment-2080410925
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
0:00:00.266347674 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now inactive
0:00:00.511464359 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:1005:_video_sink_changed_cb:<ClapperGtkVideo@0x2347660> Video sink changed to: (NULL)
0:00:00.511491901 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:1038:_video_sink_changed_cb:<ClapperGtkVideo@0x2347660> No widget from video sink, using placeholder
0:00:00.511501669 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:1044:_video_sink_changed_cb:<ClapperGtkVideo@0x2347660> Set new video widget

(clapper:679006): Gtk-WARNING **: 16:09:07.808: Allocating size to ClapperAppWindow 0x251b420 without calling gtk_widget_measure(). How does the code know the size to allocate?
0:00:00.539143857 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now active

(clapper:679006): Gtk-WARNING **: 16:09:07.832: Allocating size to ClapperAppWindow 0x251b420 without calling gtk_widget_measure(). How does the code know the size to allocate?
0:00:02.214443466 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now inactive
0:00:02.270493884 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now active
0:00:02.416223097 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now inactive
0:00:12.148997125 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now active
0:00:12.279236648 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:907:_set_inhibit_session:<ClapperGtkVideo@0x2347660> Trying to inhibit session...

(clapper:679006): Gtk-WARNING **: 16:09:19.571: Calling org.freedesktop.portal.Inhibit.Inhibit failed: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Inhibit” on object at path /org/freedesktop/portal/desktop
0:00:12.279621873 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:937:_set_inhibit_session:<ClapperGtkVideo@0x2347660> Session inhibited
0:00:12.279972634 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now inactive
0:00:13.183247397 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now active
0:00:15.820866414 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:582:_window_is_active_cb:<ClapperGtkVideo@0x2347660> Window is now inactive
0:00:18.724117810 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:558:_fade_overlay_delay_cb:<ClapperGtkVideo@0x2347660> Can fade overlays: yes
```
