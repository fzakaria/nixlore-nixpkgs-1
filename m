From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Fri, 01 Mar 2024 07:33:32 +0000
Message-ID: <292450.c1972670166@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1972670166
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ kmail
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
org.kde.pim.akonadiserver: Starting up the Akonadi Server...
org.kde.pim.akonadiserver: Running DB initializer
kf.windowsystem: KWindowInfo is only functional when running on X11
org.kde.pim.akonadiserver: DB initializer done
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_archivemail_agent" from file "/run/current-system/sw/share/akonadi/agents/archivemailagent.desktop"
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_followupreminder_agent" from file "/run/current-system/sw/share/akonadi/agents/followupreminder.desktop"
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_knut_resource" from file "/run/current-system/sw/share/akonadi/agents/knutresource.desktop"
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_mailfilter_agent" from file "/run/current-system/sw/share/akonadi/agents/mailfilteragent.desktop"
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_mailmerge_agent" from file "/run/current-system/sw/share/akonadi/agents/mailmergeagent.desktop"
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_sendlater_agent" from file "/run/current-system/sw/share/akonadi/agents/sendlateragent.desktop"
org.kde.pim.akonadicontrol: Duplicated agent identifier "akonadi_unifiedmailbox_agent" from file "/run/current-system/sw/share/akonadi/agents/unifiedmailboxagent.desktop"
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_akonotes_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_birthdays_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_contacts_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_ical_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_imap_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_imap_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_maildir_resource" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_maildispatcher_agent" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_migration_agent" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Reference to unknown agent type "akonadi_newmailnotifier_agent" in agentsrc, creating a fake entry.
org.kde.pim.akonadicontrol: Akonadi server is now operational.
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178002cc0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb17802c5a0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb17803bf60) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb17803d9d0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb17803f5b0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178059160) )
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178002cc0) identified as "KMail Kernel ETM - 22245920"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb17802c5a0) identified as "SpecialCollectionsMonitor - 25828416"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb17803bf60) identified as "MessageListTagMonitor - 25830656"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb17803d9d0) identified as "MessageViewerMonitor - 27656464"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb17803f5b0) identified as "TagActionManagerMonitor - 24148928"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178059160) identified as "FilterManagerTagMonitor - 21877072"
org.kde.pim.akonadicore: "Unknown resource akonadi_maildir_resource_1"
org.kde.pim.akonadiserver: Error while handling command FetchCollections on connection kmail2-537748735 (0x25603d0)
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Unknown resource akonadi_maildir_resource_1"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnknown resource akonadi_maildir_resource_1"
org.kde.pim.akonadiserver: Error while handling command FetchCollections on connection kmail2-537748735 (0x25603d0)
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780a5d60) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780c0e60) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780c2850) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780c4190) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780ddb20) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780df3f0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb1780e0760) )
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780c0e60) identified as "AgentBaseChangeRecorder - 19209568"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780e0760) identified as "UnifiedMailboxChangeRecorder - 140735876470784"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780c2850) identified as "AgentBaseChangeRecorder - 32704048"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780c4190) identified as "AgentBaseChangeRecorder - 31345792"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780a5d60) identified as "AgentBaseChangeRecorder - 24644720"
org.kde.pim.akonadiserver: Handler exception when handling command FetchItems on connection akonadi_unifiedmailbox_agent (0x254c630) : Dude, WTF?!?
org.kde.pim.akonadiserver: Handler exception when handling command FetchItems on connection akonadi_unifiedmailbox_agent (0x254c630) : Dude, WTF?!?
org.kde.pim.akonadiserver: Subscriber "" disconnected
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178130bc0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178130bc0) )
org.kde.pim.akonadiserver: Subscriber "" disconnected
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178132260) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178132260) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178133cc0) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178134c70) )
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb178156370) )
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780df3f0) identified as "AgentBaseChangeRecorder - 14728896"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb1780ddb20) identified as "AgentBaseChangeRecorder - 35342336"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178132260) identified as "Archive Mail Kernel ETM - 14474464"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178134c70) identified as "ArchiveMailCollectionMonitor - 10505792"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178130bc0) identified as "MailFilter Kernel ETM - 35225360"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178133cc0) identified as "MailFilterCollectionMonitor - 35494208"
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb178156370) identified as "MailFilterItemMonitor - 35533568"
org.kde.pim.akonadiserver: New notification connection (registered as Akonadi::Server::NotificationSubscriber(0x7fb17819ea50) )
org.kde.pim.akonadiserver: Subscriber Akonadi::Server::NotificationSubscriber(0x7fb17819ea50) identified as "SpecialCollectionsMonitor - 35416784"
org.kde.pim.akonadiserver: Subscriber "TagActionManagerMonitor - 24148928" disconnected
org.kde.pim.akonadiserver: Subscriber "SpecialCollectionsMonitor - 25828416" disconnected
org.kde.pim.akonadiserver: Subscriber "MessageViewerMonitor - 27656464" disconnected
org.kde.pim.akonadiserver: Subscriber "FilterManagerTagMonitor - 21877072" disconnected
org.kde.pim.akonadiserver: Subscriber "KMail Kernel ETM - 22245920" disconnected
org.kde.pim.akonadiserver: Subscriber "MessageListTagMonitor - 25830656" disconnected
```
