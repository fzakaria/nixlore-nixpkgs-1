From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom-us does not start
Date: Mon, 04 Mar 2024 16:09:14 +0000
Message-ID: <267663.c1976934684@nixpkgs.nixlore.dev>
In-Reply-To: <267663@nixpkgs.nixlore.dev>
References: <267663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267663#issuecomment-1976934684
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on `nixos-unstable`, Zoom also fails to start for me, in that the graphical user interface never shows up.
When I run `zoom-us` in a terminal, the command keeps running until I `Ctrl-C`, but the user interface never opens (also not from browser).

Logs from .zoom/logs/zoom_stdout_sterr.log:

```
ZoomLauncher started.
Zoom path is: /nix/store/0pacq3mb65blylsydwdbx7hnlph03pyq-zoom-5.17.5.2543/opt/zoom
cmd line: 
Start subprocess: /nix/store/0pacq3mb65blylsydwdbx7hnlph03pyq-zoom-5.17.5.2543/opt/zoom/zoom sucessfully,  process pid: 237271 
sh: line 1: pactl: command not found
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

zoom started.
sh: line 1: pactl: command not found
sh: line 1: pactl: command not found
                                                          ClassClass            AppApp            LibLib  Possible Culprit FlagsPossible Culprit Flags

                                resip::resip::ConnectionConnection       656     656       656     656  

                                            resip::resip::DataData        36      36        36      36  

                                  resip::resip::DnsResultDnsResult      1080    1080      1080    1080  

                                      resip::resip::HeadersHeaders         1       1         1       1  

                    resip::resip::MsgHeaderScannerMsgHeaderScanner        40      40        40       40
  
                               resip::resip::SipMessageSipMessage      5224    5224      5224    5224  

                  resip::resip::TransportSelectorTransportSelector       896     896       896     896  

                                          resip::resip::TupleTuple       128     128       128     128  

                           resip:: UdpTransportresip:: UdpTransport    1144      1144    1144      1144
  
                  resip:: GenericIPAddressresip:: GenericIPAddress      28        28      28        28
 


zoom started.
zoom started.
CefInitialize init --1
Client: Breakpad is using Single Client Mode! client fd = -1
sh: line 1: pactl: command not found
                             Class      App      Lib Possible Culprit Flags
                resip::Connection      656      656 
                      resip::Data       36       36 
                 resip::DnsResult     1080     1080 
                   resip::Headers        1        1 
          resip::MsgHeaderScanner       40       40 
                resip::SipMessage     5224     5224 
         resip::TransportSelector      896      896 
                     resip::Tuple      128      128 
              resip::UdpTransport     1144     1144 
          resip::GenericIPAddress       28       28 

sh: line 1: pactl: command not found
zoom started.
sh: line 1: pactl: command not found
```
