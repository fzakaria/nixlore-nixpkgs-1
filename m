From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: 8.11.1 -> 8.12.0
Date: Fri, 07 Feb 2025 03:26:44 +0000
Message-ID: <379541.c2641846500@nixpkgs.nixlore.dev>
In-Reply-To: <379541@nixpkgs.nixlore.dev>
References: <379541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379541#issuecomment-2641846500
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on aarch64-darwin

```
curl-aarch64-darwin> ***************************************** 
curl-aarch64-darwin> RUN: failed to start the HTTP server
curl-aarch64-darwin> test 0019...OK (19  out of 1584, remaining: 07:16, took 0.066s, duration: 00:05)
curl-aarch64-darwin> test 0020...OK (20  out of 1584, remaining: 06:57, took 0.037s, duration: 00:05)
curl-aarch64-darwin> test 0075...OK (75  out of 1584, remaining: 01:48, took 0.036s, duration: 00:05)
curl-aarch64-darwin> Failed to start sockfilt! at ./ftpserver.pl line 436.
curl-aarch64-darwin> RUN: failed to start the FTP server
curl-aarch64-darwin> test 0200...OK (196 out of 1584, remaining: 03:34, took 0.053s, duration: 00:30)
curl-aarch64-darwin> test 0201...OK (197 out of 1584, remaining: 03:33, took 0.036s, duration: 00:30)
curl-aarch64-darwin> test 0202...OK (198 out of 1584, remaining: 03:32, took 0.037s, duration: 00:30)
curl-aarch64-darwin> test 0203...OK (199 out of 1584, remaining: 03:31, took 0.036s, duration: 00:30)
curl-aarch64-darwin> test 0204...OK (200 out of 1584, remaining: 03:30, took 0.036s, duration: 00:30)
curl-aarch64-darwin> test 0205...OK (201 out of 1584, remaining: 03:29, took 0.036s, duration: 00:30)
curl-aarch64-darwin> test 0219...OK (215 out of 1584, remaining: 03:13, took 0.035s, duration: 00:30)
curl-aarch64-darwin> test 0231...OK (227 out of 1584, remaining: 03:02, took 0.036s, duration: 00:30)
curl-aarch64-darwin> RUN: failed to start the HTTP-IPv6 server
curl-aarch64-darwin> Failed to start sockfilt! at ./ftpserver.pl line 436.
curl-aarch64-darwin> RUN: failed to start the FTP-IPv6 server
curl-aarch64-darwin> RUN: failed to start the TFTP server
curl-aarch64-darwin> test 0288...OK (284 out of 1584, remaining: 03:29, took 0.076s, duration: 00:45)
curl-aarch64-darwin> test 0333...OK (328 out of 1584, remaining: 02:55, took 0.036s, duration: 00:45)
curl-aarch64-darwin> test 0370...OK (361 out of 1584, remaining: 02:35, took 0.035s, duration: 00:45)
curl-aarch64-darwin> test 0378...OK (367 out of 1584, remaining: 02:32, took 0.036s, duration: 00:45)
curl-aarch64-darwin> test 0411...OK (399 out of 1584, remaining: 02:16, took 0.035s, duration: 00:45)
curl-aarch64-darwin> test 0422...OK (408 out of 1584, remaining: 02:12, took 0.035s, duration: 00:45)
curl-aarch64-darwin> test 0460...OK (440 out of 1584, remaining: 01:59, took 0.035s, duration: 00:45)
curl-aarch64-darwin> test 0462...OK (442 out of 1584, remaining: 01:58, took 0.035s, duration: 00:46)
curl-aarch64-darwin> test 0467...OK (444 out of 1584, remaining: 01:58, took 0.035s, duration: 00:46)
curl-aarch64-darwin> Failed to start sockfilt! at ./ftpserver.pl line 436.
curl-aarch64-darwin> RUN: failed to start the POP3 server
curl-aarch64-darwin> test 0484...OK (460 out of 1584, remaining: 02:05, took 0.074s, duration: 00:51)
curl-aarch64-darwin> test 0485...OK (461 out of 1584, remaining: 02:04, took 0.036s, duration: 00:51)
curl-aarch64-darwin> test 0496...OK (469 out of 1584, remaining: 02:01, took 0.035s, duration: 00:51)
curl-aarch64-darwin> test 0501...OK (474 out of 1584, remaining: 02:00, took 0.344s, duration: 00:51)
curl-aarch64-darwin> test 0502...OK (475 out of 1584, remaining: 02:01, took 0.360s, duration: 00:51)
curl-aarch64-darwin> test 0504...OK (477 out of 1584, remaining: 02:01, took 0.355s, duration: 00:52)
curl-aarch64-darwin> test 0509...OK (481 out of 1584, remaining: 02:00, took 0.355s, duration: 00:52)
curl-aarch64-darwin> test 0517...OK (489 out of 1584, remaining: 01:58, took 0.359s, duration: 00:53)
curl-aarch64-darwin> test 0543...OK (515 out of 1584, remaining: 01:50, took 0.356s, duration: 00:53)
curl-aarch64-darwin> test 0557...OK (529 out of 1584, remaining: 01:47, took 0.358s, duration: 00:53)
curl-aarch64-darwin> RUN: failed to start the RTSP server
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Use of uninitialized value $USER in substitution iterator at servers.pm line 3134.
curl-aarch64-darwin> test 0632...OK (602 out of 1584, remaining: 01:36, took 0.055s, duration: 00:58)
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Failed to start sockfilt! at ./ftpserver.pl line 436.
curl-aarch64-darwin> RUN: failed to start the SMTP server
curl-aarch64-darwin> Failed to start sockfilt! at ./ftpserver.pl line 436.
curl-aarch64-darwin> RUN: failed to start the IMAP server
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> test 0680...OK (648 out of 1584, remaining: 01:39, took 0.060s, duration: 01:09)
curl-aarch64-darwin> test 0686...OK (654 out of 1584, remaining: 01:38, took 0.036s, duration: 01:09)
curl-aarch64-darwin> RUN: failed to start the SOCKS server
curl-aarch64-darwin> test 0971...OK (859 out of 1584, remaining: 01:16, took 0.017s, duration: 01:30)
curl-aarch64-darwin> test 1013...OK (900 out of 1584, remaining: 01:09, took 0.846s, duration: 01:31)
curl-aarch64-darwin> test 1014...OK (901 out of 1584, remaining: 01:09, took 0.069s, duration: 01:31)
curl-aarch64-darwin> test 1016...OK (903 out of 1584, remaining: 01:09, took 0.036s, duration: 01:31)
curl-aarch64-darwin> test 1017...OK (904 out of 1584, remaining: 01:08, took 0.036s, duration: 01:31)
curl-aarch64-darwin> test 1018...OK (905 out of 1584, remaining: 01:08, took 0.036s, duration: 01:31)
curl-aarch64-darwin> test 1019...OK (906 out of 1584, remaining: 01:08, took 0.036s, duration: 01:31)
curl-aarch64-darwin> test 1020...OK (907 out of 1584, remaining: 01:08, took 0.036s, duration: 01:31)
curl-aarch64-darwin> test 1022...OK (909 out of 1584, remaining: 01:08, took 0.185s, duration: 01:31)
curl-aarch64-darwin> test 1023...OK (910 out of 1584, remaining: 01:08, took 0.055s, duration: 01:32)
curl-aarch64-darwin> test 1027...OK (913 out of 1584, remaining: 01:07, took 0.040s, duration: 01:32)
curl-aarch64-darwin> test 1063...OK (947 out of 1584, remaining: 01:01, took 0.037s, duration: 01:32)
curl-aarch64-darwin> test 1084...OK (968 out of 1584, remaining: 00:58, took 0.037s, duration: 01:32)
curl-aarch64-darwin> test 1085...OK (969 out of 1584, remaining: 00:58, took 0.185s, duration: 01:32)
curl-aarch64-darwin> test 1119...OK (1001 out of 1584, remaining: 00:54, took 0.494s, duration: 01:32)
curl-aarch64-darwin> test 1132...OK (1014 out of 1584, remaining: 00:52, took 0.017s, duration: 01:32)
curl-aarch64-darwin> test 1135...OK (1017 out of 1584, remaining: 00:51, took 0.017s, duration: 01:32)
curl-aarch64-darwin> test 1139...OK (1021 out of 1584, remaining: 00:51, took 0.017s, duration: 01:32)
curl-aarch64-darwin> test 1140...OK (1022 out of 1584, remaining: 00:51, took 0.031s, duration: 01:32)
curl-aarch64-darwin> test 1145...OK (1027 out of 1584, remaining: 00:50, took 0.037s, duration: 01:32)
curl-aarch64-darwin> test 1146...OK (1028 out of 1584, remaining: 00:50, took 0.037s, duration: 01:33)
curl-aarch64-darwin> test 1165...OK (1047 out of 1584, remaining: 00:47, took 0.040s, duration: 01:33)
curl-aarch64-darwin> test 1167...OK (1049 out of 1584, remaining: 00:47, took 0.427s, duration: 01:33)
curl-aarch64-darwin> test 1169...OK (1051 out of 1584, remaining: 00:47, took 0.041s, duration: 01:33)
curl-aarch64-darwin> test 1173...OK (1055 out of 1584, remaining: 00:46, took 0.060s, duration: 01:33)
curl-aarch64-darwin> test 1175...OK (1057 out of 1584, remaining: 00:46, took 0.008s, duration: 01:33)
curl-aarch64-darwin> test 1177...OK (1059 out of 1584, remaining: 00:46, took 0.008s, duration: 01:33)
curl-aarch64-darwin> test 1185...OK (1064 out of 1584, remaining: 00:45, took 0.020s, duration: 01:33)
curl-aarch64-darwin> RUN: failed to start the MQTT server
curl-aarch64-darwin> RUN: failed to start the GOPHER server
curl-aarch64-darwin> RUN: failed to start the GOPHER-IPv6 server
curl-aarch64-darwin> test 1220...OK (1097 out of 1584, remaining: 00:50, took 0.069s, duration: 01:52)
curl-aarch64-darwin> test 1222...OK (1099 out of 1584, remaining: 00:49, took 0.133s, duration: 01:53)
curl-aarch64-darwin> RUN: failed to start the HTTP2 server
curl-aarch64-darwin> test 1234...OK (1111 out of 1584, remaining: 00:50, took 0.073s, duration: 01:58)
curl-aarch64-darwin> test 1236...OK (1113 out of 1584, remaining: 00:50, took 0.036s, duration: 01:58)
curl-aarch64-darwin> test 1260...OK (1137 out of 1584, remaining: 00:46, took 0.036s, duration: 01:58)
curl-aarch64-darwin> test 1263...OK (1140 out of 1584, remaining: 00:46, took 0.035s, duration: 01:58)
curl-aarch64-darwin> test 1264...OK (1141 out of 1584, remaining: 00:45, took 0.036s, duration: 01:58)
curl-aarch64-darwin> test 1268...OK (1145 out of 1584, remaining: 00:45, took 0.035s, duration: 01:58)
curl-aarch64-darwin> test 1269...OK (1146 out of 1584, remaining: 00:45, took 0.035s, duration: 01:58)
curl-aarch64-darwin> test 1275...OK (1152 out of 1584, remaining: 00:44, took 0.008s, duration: 01:58)
curl-aarch64-darwin> test 1276...OK (1153 out of 1584, remaining: 00:44, took 0.012s, duration: 01:58)
curl-aarch64-darwin> test 1279...OK (1156 out of 1584, remaining: 00:43, took 0.012s, duration: 01:58)
curl-aarch64-darwin> test 1281...OK (1158 out of 1584, remaining: 00:43, took 0.035s, duration: 01:58)
curl-aarch64-darwin> test 1291...OK (1168 out of 1584, remaining: 00:42, took 0.041s, duration: 01:58)
curl-aarch64-darwin> test 1301...OK (1175 out of 1584, remaining: 00:41, took 0.337s, duration: 01:58)
curl-aarch64-darwin> test 1409...OK (1266 out of 1584, remaining: 00:29, took 0.037s, duration: 01:58)
curl-aarch64-darwin> test 1410...OK (1267 out of 1584, remaining: 00:29, took 0.035s, duration: 01:58)
curl-aarch64-darwin> test 1427...OK (1282 out of 1584, remaining: 00:28, took 0.035s, duration: 01:58)
curl-aarch64-darwin> test 1435...OK (1290 out of 1584, remaining: 00:27, took 1.123s, duration: 02:00)
curl-aarch64-darwin> test 1436...OK (1291 out of 1584, remaining: 00:27, took 0.073s, duration: 02:00)
curl-aarch64-darwin> test 1440...OK (1295 out of 1584, remaining: 00:26, took 0.035s, duration: 02:00)
curl-aarch64-darwin> test 1441...OK (1296 out of 1584, remaining: 00:26, took 0.035s, duration: 02:00)
curl-aarch64-darwin> test 1442...OK (1297 out of 1584, remaining: 00:26, took 0.035s, duration: 02:00)
curl-aarch64-darwin> test 1445...OK (1300 out of 1584, remaining: 00:26, took 0.054s, duration: 02:00)
curl-aarch64-darwin> Can't start ssh server due to lack of USER name
curl-aarch64-darwin> test 1447...OK (1302 out of 1584, remaining: 00:26, took 0.036s, duration: 02:00)
curl-aarch64-darwin> Couldn't create tcp server socket: IO::Socket::INET: Operation not permitted
curl-aarch64-darwin> make[1]: *** [Makefile:829: quiet-test] Error 1
curl-aarch64-darwin> make[1]: Leaving directory '/private/tmp/nix-build-curl-8.12.0.drv-1/curl-8.12.0/tests'
curl-aarch64-darwin> make: *** [Makefile:1082: test] Error 2`
```
