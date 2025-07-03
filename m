From: "Nanamiiiii" <Nanamiiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge fails to sync settings for work account
Date: Thu, 03 Jul 2025 13:32:01 +0000
Message-ID: <343401.c3032283616@nixpkgs.nixlore.dev>
In-Reply-To: <343401@nixpkgs.nixlore.dev>
References: <343401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343401#issuecomment-3032283616
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `sync_diagnostics.log` from `edge://sync-internals`

138.0.3351.65 (Not works)
```
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Bookmarks
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Preferences
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Passwords
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Autofill Profiles
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Autofill
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Extensions
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Sessions
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Extension settings
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: History Delete Directives
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Device Info
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: User Consents
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Send Tab To Self
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Web Apps
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: History
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Saved Tab Group
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: WebAuthn Credentials
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Collection
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Edge E Drop
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Edge Hub App Usage
2025-07-03 13:06:43.813: [INFO][Sync] Stopped: Edge Wallet
2025-07-03 13:06:43.813: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:06:43.813: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:06:43.834: [INFO][Sync] Try to start sync engine
2025-07-03 13:06:43.835: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Encryption Keys
2025-07-03 13:06:43.835: [INFO][SyncEngineBackend::LoadAndConnectNigoriController] Load and connect Nigori controller
2025-07-03 13:06:43.835: [INFO][SyncEngineBackend::DoInitialize] Control Types added: Encryption Keys
2025-07-03 13:06:43.835: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download: Encryption Keys with reason: 3
2025-07-03 13:06:43.835: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Configure job was blocked
2025-07-03 13:06:43.836: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:06:43.836: [INFO][SyncAuthManager::EdgeLogTokenErrorState] Token error with: None for account type: AAD
2025-07-03 13:06:43.836: [INFO][Sync] Credentials changed for: EdgeSyncKeyDataScope
2025-07-03 13:06:43.836: [INFO][SyncEngineBackend::DoUpdateKeyDataCredentials] Update key data credentials
2025-07-03 13:06:43.845: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:06:43.845: [INFO][SyncAuthManager::EdgeLogTokenErrorState] Token error with: None for account type: AAD
2025-07-03 13:06:43.845: [INFO][Sync] Credentials changed for: EdgeSyncScopeNew
2025-07-03 13:06:43.845: [INFO][SyncEngineBackend::DoUpdateCredentials] Update credentials
2025-07-03 13:06:43.845: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Blocked types:  and types to download: Encryption Keys
2025-07-03 13:06:43.983: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Syncer error: Success
2025-07-03 13:06:43.983: [INFO][SyncEngineBackend::DoUpdateKeyDataCredentials] Update key data credentials
```
137.0.3296.93 (Works correctly)
```
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Bookmarks
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Preferences
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Passwords
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Autofill Profiles
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Autofill
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Extensions
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Sessions
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Extension settings
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: History Delete Directives
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Device Info
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: User Consents
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Send Tab To Self
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Web Apps
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: History
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Saved Tab Group
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: WebAuthn Credentials
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Collection
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Edge E Drop
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Edge Hub App Usage
2025-07-03 13:09:02.410: [INFO][Sync] Stopped: Edge Wallet
2025-07-03 13:09:02.410: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:09:02.410: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:09:02.427: [INFO][Sync] Try to start sync engine
2025-07-03 13:09:02.428: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Encryption Keys
2025-07-03 13:09:02.428: [INFO][SyncEngineBackend::LoadAndConnectNigoriController] Load and connect Nigori controller
2025-07-03 13:09:02.428: [INFO][SyncEngineBackend::DoInitialize] Control Types added: Encryption Keys
2025-07-03 13:09:02.428: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download: Encryption Keys with reason: 3
2025-07-03 13:09:02.428: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Configure job was blocked
2025-07-03 13:09:02.429: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:09:02.429: [INFO][SyncAuthManager::EdgeLogTokenErrorState] Token error with: None for account type: AAD
2025-07-03 13:09:02.429: [INFO][Sync] Credentials changed for: EdgeSyncKeyDataScope
2025-07-03 13:09:02.430: [INFO][SyncEngineBackend::DoUpdateKeyDataCredentials] Update key data credentials
2025-07-03 13:09:02.432: [INFO][SyncAuthManager::SetLastAuthError] Current auth error: None
2025-07-03 13:09:02.432: [INFO][SyncAuthManager::EdgeLogTokenErrorState] Token error with: None for account type: AAD
2025-07-03 13:09:02.432: [INFO][Sync] Credentials changed for: EdgeSyncScopeNew
2025-07-03 13:09:02.432: [INFO][SyncEngineBackend::DoUpdateCredentials] Update credentials
2025-07-03 13:09:02.432: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Blocked types:  and types to download: Encryption Keys
2025-07-03 13:09:03.470: [INFO][SyncEngineBackend::DoUpdateKeyDataCredentials] Update key data credentials
2025-07-03 13:09:03.474: [INFO][Sync] Started DataTypeManager configuration, reason: 4
2025-07-03 13:09:03.475: [INFO][Sync] Configuring for: Bookmarks, Preferences, Passwords, Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Device Info, User Consents, Send Tab To Self, Web Apps, History, Saved Tab Group, WebAuthn Credentials, Collection, Edge E Drop, Edge Hub App Usage, Edge Wallet, Encryption Keys, reason: 3, current state: 0
2025-07-03 13:09:03.475: [INFO][SyncEngineBackend::DoStartConfiguration] Start configuration
2025-07-03 13:09:03.477: [INFO][Sync] Configure, desired: Bookmarks, Preferences, Passwords, Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Device Info, User Consents, Send Tab To Self, Web Apps, History, Saved Tab Group, WebAuthn Credentials, Collection, Edge E Drop, Edge Hub App Usage, Edge Wallet, Encryption Keys; Allow fail: 
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Bookmarks
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Preferences
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Passwords
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Autofill Profiles
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Autofill
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Extensions
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Sessions
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Extension settings
2025-07-03 13:09:03.477: [INFO][Sync] Loading: History Delete Directives
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Device Info
2025-07-03 13:09:03.477: [INFO][Sync] Loading: User Consents
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Send Tab To Self
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Web Apps
2025-07-03 13:09:03.477: [INFO][Sync] Loading: History
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Saved Tab Group
2025-07-03 13:09:03.477: [INFO][Sync] Loading: WebAuthn Credentials
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Collection
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Edge E Drop
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Edge Hub App Usage
2025-07-03 13:09:03.477: [INFO][Sync] Loading: Edge Wallet
2025-07-03 13:09:03.483: [INFO][Sync] All data types are ready for configure.
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Bookmarks
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Preferences
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Passwords
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Autofill Profiles
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Autofill
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Extensions
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Sessions
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Extension settings
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for History Delete Directives
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Device Info
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Send Tab To Self
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Web Apps
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for History
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Saved Tab Group
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for WebAuthn Credentials
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Collection
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Edge E Drop
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Edge Hub App Usage
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::NudgeForInitialDownload] Initial download nudge for Edge Wallet
2025-07-03 13:09:03.484: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download:  with reason: 3
2025-07-03 13:09:03.484: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: 
2025-07-03 13:09:03.485: [INFO][Sync] ConfigurationDone, failed: , succeeded: , remaining count: 4
2025-07-03 13:09:03.485: [INFO][Sync] Prepare to configure types: Preferences, Passwords, Device Info, Send Tab To Self, Edge E Drop, Encryption Keys
2025-07-03 13:09:03.485: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download: Preferences, Passwords, Device Info, Send Tab To Self, Edge E Drop, Encryption Keys with reason: 3
2025-07-03 13:09:03.485: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Blocked types:  and types to download: Preferences, Passwords, Device Info, Send Tab To Self, Edge E Drop, Encryption Keys
2025-07-03 13:09:03.603: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: Preferences, Passwords, Device Info, Send Tab To Self, Edge E Drop, Encryption Keys
2025-07-03 13:09:03.607: [INFO][Sync] ConfigurationDone, failed: , succeeded: Preferences, Passwords, Device Info, Send Tab To Self, Edge E Drop, Encryption Keys, remaining count: 3
2025-07-03 13:09:03.607: [INFO][Sync] Prepare to configure types: Bookmarks, Encryption Keys
2025-07-03 13:09:03.607: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download: Bookmarks, Encryption Keys with reason: 3
2025-07-03 13:09:03.607: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Blocked types:  and types to download: Bookmarks, Encryption Keys
2025-07-03 13:09:03.693: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: Bookmarks, Encryption Keys
2025-07-03 13:09:03.710: [INFO][Sync] ConfigurationDone, failed: , succeeded: Bookmarks, Encryption Keys, remaining count: 2
2025-07-03 13:09:03.710: [INFO][Sync] Prepare to configure types: Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Web Apps, Saved Tab Group, WebAuthn Credentials, Collection, Edge Hub App Usage, Edge Wallet, Encryption Keys
2025-07-03 13:09:03.710: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download: Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Web Apps, Saved Tab Group, WebAuthn Credentials, Collection, Edge Hub App Usage, Edge Wallet, Encryption Keys with reason: 3
2025-07-03 13:09:03.710: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Blocked types:  and types to download: Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Web Apps, Saved Tab Group, WebAuthn Credentials, Collection, Edge Hub App Usage, Edge Wallet, Encryption Keys
2025-07-03 13:09:03.823: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Web Apps, Saved Tab Group, WebAuthn Credentials, Collection, Edge Hub App Usage, Edge Wallet, Encryption Keys
2025-07-03 13:09:03.824: [INFO][Sync] ConfigurationDone, failed: , succeeded: Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Web Apps, Saved Tab Group, WebAuthn Credentials, Collection, Edge Hub App Usage, Edge Wallet, Encryption Keys, remaining count: 1
2025-07-03 13:09:03.826: [INFO][Sync] Prepare to configure types: History, Encryption Keys
2025-07-03 13:09:03.826: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download: History, Encryption Keys with reason: 3
2025-07-03 13:09:03.826: [INFO][SyncSchedulerImpl::DoConfigurationSyncCycleJob] Blocked types:  and types to download: History, Encryption Keys
2025-07-03 13:09:03.897: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: History, Encryption Keys
2025-07-03 13:09:03.898: [INFO][Sync] ConfigurationDone, failed: , succeeded: History, Encryption Keys, remaining count: 0
2025-07-03 13:09:03.900: [INFO][Sync]     Configuration completed, state: 3
2025-07-03 13:09:03.900: [INFO][Sync] Configured DataTypeManager: Ok
2025-07-03 13:09:03.901: [INFO][SyncEngineBackend::DoStartSyncing] Start syncing
2025-07-03 13:09:05.398: [INFO][Sync] Started DataTypeManager configuration, reason: 1
2025-07-03 13:09:05.398: [INFO][Sync] Configuring for: Bookmarks, Preferences, Passwords, Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Device Info, User Consents, Send Tab To Self, Web Apps, History, Saved Tab Group, WebAuthn Credentials, Collection, Edge E Drop, Edge Hub App Usage, Edge Wallet, Encryption Keys, reason: 1, current state: 3
2025-07-03 13:09:05.398: [INFO][SyncEngineBackend::DoStartConfiguration] Start configuration
2025-07-03 13:09:05.399: [INFO][Sync] Configure, desired: Bookmarks, Preferences, Passwords, Autofill Profiles, Autofill, Extensions, Sessions, Extension settings, History Delete Directives, Device Info, User Consents, Send Tab To Self, Web Apps, History, Saved Tab Group, WebAuthn Credentials, Collection, Edge E Drop, Edge Hub App Usage, Edge Wallet, Encryption Keys; Allow fail: 
2025-07-03 13:09:05.399: [INFO][Sync] All data types are ready for configure.
2025-07-03 13:09:05.399: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download:  with reason: 1
2025-07-03 13:09:05.399: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: 
2025-07-03 13:09:05.416: [INFO][Sync] ConfigurationDone, failed: , succeeded: , remaining count: 4
2025-07-03 13:09:05.416: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download:  with reason: 1
2025-07-03 13:09:05.416: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: 
2025-07-03 13:09:05.423: [INFO][Sync] ConfigurationDone, failed: , succeeded: , remaining count: 3
2025-07-03 13:09:05.423: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download:  with reason: 1
2025-07-03 13:09:05.423: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: 
2025-07-03 13:09:05.426: [INFO][Sync] ConfigurationDone, failed: , succeeded: , remaining count: 2
2025-07-03 13:09:05.426: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download:  with reason: 1
2025-07-03 13:09:05.426: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: 
2025-07-03 13:09:05.431: [INFO][Sync] ConfigurationDone, failed: , succeeded: , remaining count: 1
2025-07-03 13:09:05.433: [INFO][SyncManagerImpl::ConfigureSyncer] Types to download:  with reason: 1
2025-07-03 13:09:05.433: [INFO][SyncEngineBackend::DoFinishConfigureDataTypes] Failed to download types:  and succeeded types: 
2025-07-03 13:09:05.434: [INFO][Sync] ConfigurationDone, failed: , succeeded: , remaining count: 0
2025-07-03 13:09:05.436: [INFO][Sync]     Configuration completed, state: 3
2025-07-03 13:09:05.436: [INFO][Sync] Configured DataTypeManager: Ok
2025-07-03 13:09:05.438: [INFO][SyncEngineBackend::DoStartSyncing] Start syncing
```
