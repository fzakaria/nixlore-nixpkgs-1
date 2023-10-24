From: "Philopateer2099" <Philopateer2099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify not working
Date: Tue, 24 Oct 2023 22:28:51 +0000
Message-ID: <263197.c1778144328@nixpkgs.nixlore.dev>
In-Reply-To: <263197@nixpkgs.nixlore.dev>
References: <263197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263197#issuecomment-1778144328
X-GitHub-Login: Philopateer2099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see spicetify in the error message. Can you confirm if this issue happens without spicetify?

whither i use it or not it doesn't work

```
spotify
/home/philopater/.nix-profile/bin/spotify: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /home/philopater/.nix-profile/bin/spotify)
/nix/store/wl7cxfbga9r01hnwxnkd34saiwz9s63b-spotify-1.2.13.661.ga588f749/share/spotify/.spotify-wrapped: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/wl7cxfbga9r01hnwxnkd34saiwz9s63b-spotify-1.2.13.661.ga588f749/share/spotify/.spotify-wrapped)
/nix/store/wl7cxfbga9r01hnwxnkd34saiwz9s63b-spotify-1.2.13.661.ga588f749/share/spotify/.spotify-wrapped: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/wl7cxfbga9r01hnwxnkd34saiwz9s63b-spotify-1.2.13.661.ga588f749/share/spotify/.spotify-wrapped)

(spotify:34899): GLib-GIO-CRITICAL **: 17:26:20.937: g_settings_schema_source_lookup: assertion 'source != NULL' failed
/proc/self/exe: /nix/store/1f50zvph1qkkamyqfffwkydlppqpzbl9-curl-8.3.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
fish: Job 1, 'spotify' terminated by signal SIGSEGV (Address boundary error)
```

this is the error message with just spotify and .config/spotify and .cache/spotify uninstalled 

we also tried in the discord to run an external configuration from Greg-L 

and xwayland was off I turned it on and it still doesn't work
