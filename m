From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Fri, 07 Jun 2024 12:07:43 +0000
Message-ID: <316216.c2154702969@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2154702969
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotify won't display anything for me.
![Spotify_2024-06-07--001](https://github.com/NixOS/nixpkgs/assets/10133257/a90037bb-c33b-42bf-9f24-bfe7b057da52)

if started from terminal, I see this:
```
/home/USER/.nix-profile/bin/spotify: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /home/USER/.nix-profile/bin/spotify)
/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
/nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/b56s7fa6wjjh2wm0qrn7rjivxi6517yr-spotify-1.2.31.1205.g4d59ad7c/share/spotify/.spotify-wrapped)
[libprotobuf ERROR wire_format_lite.cc:618] String field 'spotify.event_sender.proto.DroppedEvents.DroppedEventsBySequenceIdEntry.key' contains invalid UTF-8 data when parsing a protocol buffer. Use the 'bytes' type if you intend to send raw bytes.
/proc/self/exe: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)

(spotify:100314): GLib-GIO-CRITICAL **: 14:02:53.495: g_settings_schema_source_lookup: assertion 'source != NULL' failed
/proc/self/exe: /nix/store/75pcj32diphaf65qfh4ajy8yl4chzyb9-curl-8.7.1/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
```

Nothing happens in the window, i could leave it open forever nothing would change.

---

I also attempted to open a spotify-url with the program. But it doesn't react.
EDIT: I attempted to verify not just being in some kind of limbo-state of the GUI, while everything else still worked. Opening a link in spotify might've gotten me back to a known state of the app in that case.
