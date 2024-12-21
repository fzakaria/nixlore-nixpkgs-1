From: "hosmir" <hosmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vmware-horizon-client "The connection to the remote computer failed"
Date: Sat, 21 Dec 2024 10:21:30 +0000
Message-ID: <367060.c2558075429@nixpkgs.nixlore.dev>
In-Reply-To: <367060@nixpkgs.nixlore.dev>
References: <367060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367060#issuecomment-2558075429
X-GitHub-Login: hosmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Log file content from `/tmp/vmware-hossein/vmware-horizon-client-33685.log`


`2024-12-21 13:43:29.027+03:30: vmware-view 33685| Launch:349: (646B6E5AD390) Start launching 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int'.
2024-12-21 13:43:29.027+03:30: vmware-view 33685| Launch:388: launching 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int'.
2024-12-21 13:43:29.028+03:30: vmware-view 33685| Send request successful: 0x646b6ed35470
2024-12-21 13:43:29.028+03:30: vmware-view 33685| TaskCombiner: CdkGetLaunchItemConnectionTask(TODO) added, group task num:1, total task num:1.
2024-12-21 13:43:29.028+03:30: vmware-view 33685| TaskCombiner: CdkSetUserGlobalPreferencesTask(TODO) added, group task num:2, total task num:2.
2024-12-21 13:43:29.028+03:30: vmware-view 33685| TaskCombiner: Group Tasks(2):CdkGetLaunchItemConnectionTask(TODO),CdkSetUserGlobalPreferencesTask(TODO),
2024-12-21 13:43:29.028+03:30: vmware-view 33685| No global user preferences have changed, so not sending the message to the broker.
2024-12-21 13:43:29.028+03:30: vmware-view 33685| TaskCombiner: Select CdkGetLaunchItemConnectionTask(REDY) as the new leaf task for removal of CdkSetUserGlobalPreferencesTask(DONE).
2024-12-21 13:43:29.028+03:30: vmware-view 33685| TaskCombiner: CdkSetUserGlobalPreferencesTask(DONE) removed, group task num:1, total task num:1.
2024-12-21 13:43:29.028+03:30: vmware-view 33685| CdkClientInfoGetDisplayInfo: systemDpi set to 96 numDisplays set to 3.
2024-12-21 13:43:29.028+03:30: vmware-view 33685| CdkClientInfoGetDisplayInfo: Retrieve the monitors information for mode 'Windowed'.
2024-12-21 13:43:29.031+03:30: vmware-view 33685| TaskCombiner: CreateRequest for CdkGetLaunchItemConnectionTask(REDY).
2024-12-21 13:43:29.031+03:30: vmware-view 33685| Send request successful: 0x646b6ee088d0
2024-12-21 13:43:29.173+03:30: vmware-view 33685| Verify server's certificate for Request 0x646b6ee5f7e0
2024-12-21 13:43:29.173+03:30: vmware-view 33685| Find rpc request 0x646b6ee5f7e0 from list
2024-12-21 13:43:29.173+03:30: vmware-view 33685| Need to download CRL from http://crl.certum.pl/dvcasha2.crl.
2024-12-21 13:43:29.173+03:30: vmware-view 33685| Ignoring invalid cert due to insecure mode (Unable to verify certificate revocation status.)
2024-12-21 13:43:29.175+03:30: vmware-view 33685| Verify server's certificate for Request 0x646b6edf08d0
2024-12-21 13:43:29.175+03:30: vmware-view 33685| Find rpc request 0x646b6ee5f7e0 from list
2024-12-21 13:43:29.175+03:30: vmware-view 33685| Find rpc request 0x646b6edf08d0 from list
2024-12-21 13:43:29.175+03:30: vmware-view 33685| Need to download CRL from http://crl.certum.pl/dvcasha2.crl.
2024-12-21 13:43:29.175+03:30: vmware-view 33685| Ignoring invalid cert due to insecure mode (Unable to verify certificate revocation status.)
2024-12-21 13:43:29.471+03:30: vmware-view 33685| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 10.
2024-12-21 13:43:29.471+03:30: vmware-view 33685| Got a response to request 10.
2024-12-21 13:43:31.087+03:30: vmware-view 33685| CdkRpc_HandleResponsesAsync: Handle Response with rpc request id: 11.
2024-12-21 13:43:31.088+03:30: vmware-view 33685| Got a response to request 11.
2024-12-21 13:43:31.088+03:30: vmware-view 33685| TaskCombiner: ParseResult for CdkGetLaunchItemConnectionTask(PEND).
2024-12-21 13:43:31.088+03:30: vmware-view 33685| The given license is NULL or empty.
2024-12-21 13:43:31.088+03:30: vmware-view 33685| operator():58: (646B6E5AD390) Remote session (646B6EE14B30) created, total 1 remote sessions.
2024-12-21 13:43:31.088+03:30: vmware-view 33685| ApplyFolderRedirectionSetting:3034: Applied Folder Redirection setting: allowAccessRemovable=True; Sharing: .
2024-12-21 13:43:31.090+03:30: vmware-view 33685| Setup:1732: Remote session (646B6EE14B30) FQDN: vdi.domain.com, IP: xxx.xxx.xxx.xxx, connection mode: TCP-only, user mode: Mixed-mode, udp proxy port: 443.
2024-12-21 13:43:31.090+03:30: vmware-view 33685| Setup:1741: Remote session (646B6EE14B30) is in single-session mode
2024-12-21 13:43:31.090+03:30: vmware-view 33685| OnSessionReady:1045: Remote session (646B6E5AD390) ready to connect: cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int (af-idc-vm02).
2024-12-21 13:43:31.101+03:30: vmware-view 33685| g_object_get: assertion 'G_IS_OBJECT (object)' failed
2024-12-21 13:43:31.101+03:30: vmware-view 33685| cdk_broker_view_clear: assertion 'CDK_IS_BROKER_VIEW(view)' failed
2024-12-21 13:43:31.101+03:30: vmware-view 33685| cdk_broker_view_add_item: assertion 'CDK_IS_BROKER_VIEW(view)' failed
2024-12-21 13:43:31.101+03:30: vmware-view 33685| g_object_set: assertion 'G_IS_OBJECT (object)' failed
2024-12-21 13:43:31.101+03:30: vmware-view 33685| g_object_set: assertion 'G_IS_OBJECT (object)' failed
2024-12-21 13:43:31.123+03:30: vmware-view 33685| Connect:484: The connection to the remote computer failed.
2024-12-21 13:43:31.123+03:30: vmware-view 33685| SetSyncToggleKeysMode:1302: SetSyncToggleKeysMode : (646B6EE91C00) failed to setup the protocol connection
2024-12-21 13:43:31.123+03:30: vmware-view 33685| TaskCombiner: CdkGetLaunchItemConnectionTask(DONE) removed, group task num:0, total task num:0.
2024-12-21 13:43:31.124+03:30: vmware-view 33685| TaskCombiner: SetResult for CdkGetLaunchItemConnectionTask(DONE).
2024-12-21 13:43:31.124+03:30: vmware-view 33685| CdkViewUsb_CloseDesktop: releasing USB devices for desktop ""
2024-12-21 13:43:31.124+03:30: vmware-view 33685| CdkViewUsb_CloseDesktop: no info found for desktop ""
2024-12-21 13:43:31.124+03:30: vmware-view 33685| ~UsbSession:150: Close USB session failed: usb ''
2024-12-21 13:43:31.124+03:30: vmware-view 33685| Disconnect:1893: Remote session (646B6EE14B30) is going to disconnect.
2024-12-21 13:43:31.124+03:30: vmware-view 33685| Disconnect:527: Disconnect remote session 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int'.
2024-12-21 13:43:31.124+03:30: vmware-view 33685| Disconnect:530: Disconnect : (646B6EE91C00) failed to setup the protocol connection
2024-12-21 13:43:31.125+03:30: vmware-view 33685| OnDisconnected:2672: Remote session (646B6EE14B30) disconnected: The connection to the remote computer failed.
2024-12-21 13:43:31.125+03:30: vmware-view 33685| OnLaunchFailed:643: The launching for 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int' failed: The connection to the remote computer failed.
2024-12-21 13:43:31.125+03:30: vmware-view 33685| CancelLaunch:428: Canceling launching for 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int'.
2024-12-21 13:43:31.125+03:30: vmware-view 33685| Disconnect:1893: Remote session (646B6EE14B30) is going to disconnect.
2024-12-21 13:43:31.125+03:30: vmware-view 33685| Disconnect:527: Disconnect remote session 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int'.
2024-12-21 13:43:31.125+03:30: vmware-view 33685| Disconnect:530: Disconnect : (646B6EE91C00) failed to setup the protocol connection
2024-12-21 13:43:31.126+03:30: vmware-view 33685| HasRemotableContent:922: HasRemotableContent : (646B6EE91C00) failed to setup the protocol connection
2024-12-21 13:43:31.126+03:30: vmware-view 33685| Disconnect:1893: Remote session (646B6EE14B30) is going to disconnect.
2024-12-21 13:43:31.126+03:30: vmware-view 33685| Disconnect:527: Disconnect remote session 'cn=vdi-outdoor,ou=applications,dc=vdi,dc=vmware,dc=int'.
2024-12-21 13:43:31.126+03:30: vmware-view 33685| Disconnect:530: Disconnect : (646B6EE91C00) failed to setup the protocol connection
2024-12-21 13:43:31.126+03:30: vmware-view 33685| OnFinal:2799: Remote session (646B6EE14B30) finalized.
2024-12-21 13:43:31.126+03:30: vmware-view 33685| OnFinal:2811: Remote session (646B6EE14B30) already disconnected, remove it from server.
2024-12-21 13:43:31.126+03:30: vmware-view 33685| operator():64: (646B6E5AD390) Remote session (646B6EE14B30) ended, total 0 remote sessions.
2024-12-21 13:43:31.133+03:30: vmware-view 33685| g_source_remove: assertion 'tag > 0' failed`
