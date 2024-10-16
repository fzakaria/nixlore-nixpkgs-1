From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Wed, 16 Oct 2024 15:16:06 +0000
Message-ID: <348821.c2417137257@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#issuecomment-2417137257
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[61173:61228:1016/171349.318046:ERROR:edge_encryption_keys_manager_aad.cc(542)] Failed to initialize EncryptionKeysProtector.
[61173:61228:1016/171349.318061:ERROR:edge_encryption_keys_manager_aad.cc(186)] Got invalid encryption keys!
[61173:61173:1016/171357.684112:ERROR:CONSOLE(1)] "Uncaught (in promise) TypeError: Failed to fetch", source: devtools://devtools/bundled/models/live-metrics/live-metrics.js (1)
[61173:61230:1016/171358.549031:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so: cannot open shared object file: No such file or directory
[61173:61230:1016/171358.549043:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-gnutls.so
.4: cannot open shared object file: No such file or directory
[61173:61230:1016/171358.549046:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-nss.so.4: cannot open shared object file: No such file or directory
[61173:61230:1016/171358.549049:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so.4: cannot open shared object file: No such file or directory
[1016/171358.561423:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[1016/171358.561506:ERROR:process_memory_range.cc(75)] read out of range
[1016/171358.567211:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so: cannot open shared object file: No such file or directory
[1016/171358.567217:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-gnutls.so.4: cannot open shared object file: No such file or directory
[1016/171358.567219:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-nss.so.4: cannot open shared object file: No such file or directory
[1016/171358.567221:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so.4: cannot open shared object file: No such file or directory
[1016/171358.568002:ERROR:process_memory_range.cc(75)] read out of range
[1016/171358.569808:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so: cannot open shared object file: No such file or directory
[1016/171358.569817:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-gnutls.so.4: cannot open shared object file: No such file or directory
[1016/171358.569819:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-nss.so.4: cannot open shared object file: No such file or directory
[1016/171358.569821:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so.4: cannot open shared object file: No such file or directory
```

was playing around with this a little bit today and when opening the dev tools on edge my browser crashed @rhysmdnz 
is that something that happens on your end too?
